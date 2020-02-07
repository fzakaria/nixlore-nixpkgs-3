From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli: disable telemetry
Date: Fri, 07 Feb 2020 21:12:15 +0000
Message-ID: <79478.c583614613@nixpkgs.nixlore.dev>
In-Reply-To: <79478@nixpkgs.nixlore.dev>
References: <79478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79478#issuecomment-583614613
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that the installation ID and telemetry options are saved in a configuration file (although the env var takes precedence):

`cat ~/.aws-sam/metadata.json`
```json
{
    "telemetryEnabled": true,
    "installationId": "<REDACTED>"
}
```
