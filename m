From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.ldap3: 2.6.1 -> 2.7
Date: Mon, 11 May 2020 18:59:38 +0000
Message-ID: <87401.r409446337@nixpkgs.nixlore.dev>
In-Reply-To: <87401@nixpkgs.nixlore.dev>
References: <87401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87401#pullrequestreview-409446337
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/87401
2 packages marked as broken and skipped:
fluidasserts python37Packages.fluidasserts

1 package failed to build:
python38Packages.apache-airflow

8 packages built:
apache-airflow matrix-synapse mitmproxy python27Packages.ldap3 python37Packages.jupyterhub-ldapauthenticator python37Packages.ldap3 python38Packages.jupyterhub-ldapauthenticator python38Packages.ldap3
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
