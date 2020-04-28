From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Itk: 5.0.1 -> 5.1.0
Date: Tue, 28 Apr 2020 05:26:38 +0000
Message-ID: <86142.r401506642@nixpkgs.nixlore.dev>
In-Reply-To: <86142@nixpkgs.nixlore.dev>
References: <86142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86142#pullrequestreview-401506642
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like h5c++ want's pkg-config to be available at runtime:
```
/nix/store/qvb7wnswcaqspp7k6v8ak18llfx89gw0-itk-5.1.0/h5c++
dir is /nix/store/qvb7wnswcaqspp7k6v8ak18llfx89gw0-itk-5.1.0
./results/itk/bin/h5c++: line 32: pkg-config: command not found
```
