From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package update required: Datadog version 6
Date: Mon, 10 Sep 2018 09:12:01 +0000
Message-ID: <46142.c419843848@nixpkgs.nixlore.dev>
In-Reply-To: <46142@nixpkgs.nixlore.dev>
References: <46142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46142#issuecomment-419843848
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following looks like a packaging error:

`/nix/store/n9mmkgs929wz5gb45czz541k9h3mg9qy-datadog-agent-6.1.4-bin/bin/agent status` returns:

```
    process
    -------
      Core Check Loader:
        Check process not found in Catalog
        
      Python Check Loader:
        No module named process
```
