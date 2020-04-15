From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: add direnv as service dependency
Date: Wed, 15 Apr 2020 01:46:29 +0000
Message-ID: <85144.c613767828@nixpkgs.nixlore.dev>
In-Reply-To: <85144@nixpkgs.nixlore.dev>
References: <85144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85144#issuecomment-613767828
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with home-manager, you can do:
```
  programs.direnv.enable = true;
  services.lorri.enable = true;
```

and you get the desired effect
