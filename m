From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maven: 3.10.2 -> 3.10.3
Date: Wed, 16 Dec 2026 18:12:18 +0000
Message-ID: <600379.c7780933264@nixpkgs.nixlore.dev>
In-Reply-To: <600379@nixpkgs.nixlore.dev>
References: <600379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600379#issuecomment-7780933264
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216181218.2VKxRDl1B7BFv-ZuK0DbXjB5Kzq6GLKmpLWQZwqwLxE@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600379 --package jchempaint --package gephi --package jmc2obj --package mmj2 --package jsign --package tabula-java --package exificient --package filius --package bytecode-viewer --package ns-usbloader --package jugglinglab --package keycloak.passthru.plugins.keycloak-2fa-sms-authenticator --package digital --package s3proxy --package jpmml-evaluator --package keycloak-config-cli --package zxing --package maven --package sportstracker --package sqlline --package java-language-server --package nzbhydra2 --package cratedb --package h2 --package tika --package checkstyle --package ninjabrain-bot --package verapdf --package jol --package keycloak.passthru.plugins.keycloak-2fa-email-authenticator --package lizzieyzy --package sonarlint-ls --package anyk --package keycloak.passthru.plugins.keycloak-secrets-vault-provider --package jaxodraw --package forge-mtg --package open-pdf-sign --package trimmomatic --package cryptomator --package keycloak.passthru.plugins.keycloak-remember-me-authenticator --package slipstream --package keycloak.passthru.plugins.keycloak-magic-link --package opendataloader-pdf --package global-platform-pro --package kotlin-interactive-shell --package convertwithmoss --package vatprism --package google-api-java-client --package swagger-codegen3 --package keycloak.passthru.plugins.keycloak-home-idp-discovery --package openapi-generator-cli --package gol --package protege --package apgdiff --package fop --package keycloak.passthru.plugins.keycloak-orgs --package secp256k1-jdk --package cryptomator-cli --package polyglot --package mvnd --package keycloak.passthru.plugins.keycloak-2fa-app-authenticator --package quark-goldleaf --package keycloak.passthru.plugins.keycloak-enforce-mfa-authenticator --package tinymediamanager --package ghidra-extensions.ghidra-delinker-extension --package joularjx --package schemaspy --package pdfsam-basic --package commafeed --package tuxguitar --package keycloak.passthru.plugins.keycloak-restrict-client-auth --package certificate-ripper --package dependency-track --package mariadb-connector-java --package megabasterd --package keycloak.passthru.plugins.keycloak-discord --package mustang-cli --package sonar-scanner-cli --package cfr --package scenebuilder --package lemminx --package openrefine`
Commit: `a70d3a17d1df06b2ae1afb8f10569cd86ec977c2`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- dependency-track
- jpmml-evaluator
- keycloak.passthru.plugins.keycloak-orgs

  ✅ 79 packages built:

- anyk
- apgdiff
- digital
- exificient
- filius
- fop
- bytecode-viewer
- forge-mtg
- gephi
- global-platform-pro
- certificate-ripper
- google-api-java-client
- h2
- jchempaint
- jmc2obj
- jol
- joularjx
- jsign
- jugglinglab
- keycloak-config-cli
- keycloak.passthru.plugins.keycloak-2fa-app-authenticator
- keycloak.passthru.plugins.keycloak-2fa-email-authenticator
- keycloak.passthru.plugins.keycloak-2fa-sms-authenticator
- keycloak.passthru.plugins.keycloak-discord
- keycloak.passthru.plugins.keycloak-enforce-mfa-authenticator
- keycloak.passthru.plugins.keycloak-home-idp-discovery
- keycloak.passthru.plugins.keycloak-magic-link
- keycloak.passthru.plugins.keycloak-remember-me-authenticator
- keycloak.passthru.plugins.keycloak-restrict-client-auth
- keycloak.passthru.plugins.keycloak-secrets-vault-provider
- kotlin-interactive-shell
- lemminx
- lizzieyzy
- mariadb-connector-java
- maven
- megabasterd
- mmj2
- mustang-cli
- mvnd
- ninjabrain-bot
- cfr
- checkstyle
- open-pdf-sign
- openapi-generator-cli
- opendataloader-pdf
- jaxodraw
- openrefine
- polyglot
- protege
- s3proxy
- nzbhydra2
- schemaspy
- cryptomator-cli
- slipstream
- sonarlint-ls
- scenebuilder
- sqlline
- ns-usbloader
- swagger-codegen3
- tabula-java
- tika
- gol
- quark-goldleaf
- vatprism
- verapdf
- zxing
- cryptomator
- tuxguitar
- java-language-server
- ghidra-extensions.ghidra-delinker-extension
- convertwithmoss
- cratedb
- secp256k1-jdk
- sportstracker
- commafeed
- sonar-scanner-cli
- trimmomatic
- tinymediamanager
- pdfsam-basic

---
### `aarch64-linux`

  ❌ 4 packages failed to build:

- dependency-track
- jpmml-evaluator
- keycloak.passthru.plugins.keycloak-orgs
- sonarlint-ls

  ✅ 73 packages built:

- checkstyle
- digital
- anyk
- fop
- apgdiff
- cryptomator-cli
- exificient
- certificate-ripper
- bytecode-viewer
- cfr
- filius
- gephi
- forge-mtg
- global-platform-pro
- gol
- h2
- google-api-java-client
- jmc2obj
- jchempaint
- jol
- joularjx
- jugglinglab
- keycloak-config-cli
- keycloak.passthru.plugins.keycloak-2fa-app-authenticator
- jsign
- keycloak.passthru.plugins.keycloak-2fa-email-authenticator
- keycloak.passthru.plugins.keycloak-2fa-sms-authenticator
- keycloak.passthru.plugins.keycloak-discord
- keycloak.passthru.plugins.keycloak-home-idp-discovery
- keycloak.passthru.plugins.keycloak-enforce-mfa-authenticator
- keycloak.passthru.plugins.keycloak-magic-link
- keycloak.passthru.plugins.keycloak-remember-me-authenticator
- keycloak.passthru.plugins.keycloak-restrict-client-auth
- keycloak.passthru.plugins.keycloak-secrets-vault-provider
- kotlin-interactive-shell
- lemminx
- lizzieyzy
- maven
- mariadb-connector-java
- megabasterd
- mmj2
- mvnd
- ninjabrain-bot
- mustang-cli
- open-pdf-sign
- openapi-generator-cli
- opendataloader-pdf
- polyglot
- protege
- s3proxy
- schemaspy
- openrefine
- sonar-scanner-cli
- sqlline
- swagger-codegen3
- tabula-java
- tika
- jaxodraw
- slipstream
- verapdf
- zxing
- nzbhydra2
- tuxguitar
- vatprism
- quark-goldleaf
- sportstracker
- scenebuilder
- ns-usbloader
- java-language-server
- secp256k1-jdk
- trimmomatic
- ghidra-extensions.ghidra-delinker-extension
- tinymediamanager

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- jpmml-evaluator
- dependency-track
- keycloak.passthru.plugins.keycloak-orgs
- sonarlint-ls
- ghidra-extensions.ghidra-delinker-extension

  ✅ 60 packages built:

- apgdiff
- bytecode-viewer
- certificate-ripper
- cfr
- checkstyle
- exificient
- jol
- gol
- fop
- keycloak-config-cli
- keycloak.passthru.plugins.keycloak-2fa-app-authenticator
- keycloak.passthru.plugins.keycloak-2fa-sms-authenticator
- keycloak.passthru.plugins.keycloak-2fa-email-authenticator
- keycloak.passthru.plugins.keycloak-discord
- keycloak.passthru.plugins.keycloak-home-idp-discovery
- keycloak.passthru.plugins.keycloak-enforce-mfa-authenticator
- keycloak.passthru.plugins.keycloak-magic-link
- keycloak.passthru.plugins.keycloak-remember-me-authenticator
- keycloak.passthru.plugins.keycloak-restrict-client-auth
- kotlin-interactive-shell
- keycloak.passthru.plugins.keycloak-secrets-vault-provider
- lizzieyzy
- mariadb-connector-java
- maven
- h2
- megabasterd
- mvnd
- ninjabrain-bot
- mustang-cli
- open-pdf-sign
- openapi-generator-cli
- jsign
- gephi
- java-language-server
- s3proxy
- google-api-java-client
- lemminx
- secp256k1-jdk
- slipstream
- sonar-scanner-cli
- jmc2obj
- swagger-codegen3
- sqlline
- ns-usbloader
- tabula-java
- digital
- trimmomatic
- verapdf
- protege
- filius
- jugglinglab
- openrefine
- jchempaint
- tuxguitar
- quark-goldleaf
- scenebuilder
- forge-mtg
- schemaspy
- jaxodraw
- tika

---

sonarlint-ls
<pre>[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  2.329 s
[INFO] Finished at: 2026-12-16T18:08:10Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal on project sonarlint-language-server: Could not resolve dependencies for project org.sonarsource.sonarlint.ls:sonarlint-language-server:jar:4.15-SNAPSHOT
[ERROR] dependency: com.google.code.gson:gson:jar:2.10.1 (compile)
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact com.google.code.gson:gson:jar:2.10.1 has not been downloaded from it before.
[ERROR] dependency: com.google.errorprone:error_prone_annotations:jar:2.36.0 (compile)
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact com.google.errorprone:error_prone_annotations:jar:2.36.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/DependencyResolutionException</pre>

---

sonarlint-ls
<pre>[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.354 s
[INFO] Finished at: 2026-12-16T18:04:24Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal on project sonarlint-language-server: Could not resolve dependencies for project org.sonarsource.sonarlint.ls:sonarlint-language-server:jar:4.15-SNAPSHOT
[ERROR] dependency: com.google.code.gson:gson:jar:2.10.1 (compile)
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact com.google.code.gson:gson:jar:2.10.1 has not been downloaded from it before.
[ERROR] dependency: com.google.errorprone:error_prone_annotations:jar:2.36.0 (compile)
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact com.google.errorprone:error_prone_annotations:jar:2.36.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/DependencyResolutionException</pre>
