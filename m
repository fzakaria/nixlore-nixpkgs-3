From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Tue, 02 Jun 2020 02:49:53 +0000
Message-ID: <24288.c637237774@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-637237774
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**List Updates**
These options now exist:
- `services.grafana.database.passwordFile`
- `services.grafana.security.secretKeyFile`
- `services.grafana.security.adminPasswordFile`

These options need an associated `passwordFile` option:
- `services.grafana.provision.datasources.*.password`
- `services.grafana.provision.datasources.*.basicAuthPassword`
