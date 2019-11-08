From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers: bump versions
Date: Fri, 08 Nov 2019 10:50:14 +0000
Message-ID: <72782.c551568004@nixpkgs.nixlore.dev>
In-Reply-To: <72782@nixpkgs.nixlore.dev>
References: <72782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72782#issuecomment-551568004
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something seems to be wrong with `terraform-providers.scaleway`.

nix-review log:

```
[104 built (1 failed), 78 copied (2045.6 MiB), 458.3 MiB DL]
error: build of '/nix/store/c5p4pfx24a5s03v8wix9ivwm6fj5hmaa-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72782
4 package failed to build:
terraform-full terraform-providers.scaleway terraform_0_11-full terragrunt

50 package were build:
terraform-providers.acme terraform-providers.alicloud terraform-providers.archive terraform-providers.aws terraform-providers.azuread terraform-providers.azurerm terraform-providers.azurestack terraform-providers.bigip terraform-providers.cloudflare terraform-providers.datadog terraform-providers.digitalocean terraform-providers.docker terraform-providers.fastly terraform-providers.flexibleengine terraform-providers.github terraform-providers.google terraform-providers.google-beta terraform-providers.hcloud terraform-providers.heroku terraform-providers.huaweicloud terraform-providers.kubernetes terraform-providers.local terraform-providers.mailgun terraform-providers.mysql terraform-providers.nomad terraform-providers.ns1 terraform-providers.nutanix terraform-providers.oci terraform-providers.openstack terraform-providers.opentelekomcloud terraform-providers.opsgenie terraform-providers.oraclepaas terraform-providers.packet terraform-providers.pagerduty terraform-providers.panos terraform-providers.postgresql terraform-providers.powerdns terraform-providers.random terraform-providers.secret terraform-providers.selectel terraform-providers.spotinst terraform-providers.tencentcloud terraform-providers.tfe terraform-providers.tls terraform-providers.triton terraform-providers.ucloud terraform-providers.vault terraform-providers.vsphere terraform-providers.yandex terraform_plugins_test
```
