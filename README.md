# Service Orchestration with Kubernetes

Welcome to the Service Orchestration with Kubernetes lab. In this exercise, you will deploy a containerized application on AWS EKS, manage it through Kubernetes, and expose it securely using the AWS Load Balancer Controller. You will then extend observability through Prometheus and Grafana.

![alt divider](assets/gradient-fade-center-steps.svg)

| Key take-away |
| :--: |
| Kubernetes orchestrates containerized workloads automatically. Integration with AWS services allows scalable, load-balanced, and observable infrastructure-as-code. |
|      |

![alt divider](assets/gradient-fade-center-steps.svg)

This exercise is part of the **Cloud Native Automation** portion of this class. It builds upon previous labs by applying orchestration concepts and introducing managed service integration through EKS and AWS networking.

## Overview

This repository demonstrates orchestration of container workloads in a managed Kubernetes environment.  
You will:

* Deploy a sample frontend application into an EKS namespace.
* Expose it internally via a ClusterIP service.
* Secure external access using an ALB ingress controller.
* Extend monitoring through Prometheus and Grafana.

The goal is to understand how Kubernetes manages deployments, services, and ingress resources to provide scalable and observable web services.

## Instructions

  * All lab steps are detailed in the [INSTRUCTIONS.md](INSTRUCTIONS.md) file. Follow them sequentially to ensure successful configuration and validation.

  * Record each command execution and result in your lab report.

## Lab Report

- Proceed to the [tasks](INSTRUCTIONS.md) and complete each section in order.

- Each completed step should be logged in a file named `CSDO1010_LAB_07_REPORT_LASTNAME_FIRSTNAME`.

- Once you have prepared your lab report, submit the lab via Moodle.

## Expected Outcomes

* Students understand the relationship between Deployments, Services, and Ingress in Kubernetes.

* Demonstrate orchestration on AWS EKS using infrastructure as code.

* Validate scaling, load balancing, and observability of applications.

## Cleanup Reminder

Before running `terraform destroy`, ensure that:

* All Ingress resources are deleted (`kubectl delete ingress --all --all-namespaces`).

* The AWS Load Balancer Controller is uninstalled.

* Residual ALBs and ENIs are removed.

This ensures clean teardown of all managed infrastructure components.
