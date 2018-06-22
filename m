From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opengl:/run/opengl-driver/lib/dri directory not generated
Date: Fri, 22 Jun 2018 23:51:11 +0000
Message-ID: <41392.c399611854@nixpkgs.nixlore.dev>
In-Reply-To: <41392@nixpkgs.nixlore.dev>
References: <41392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41392#issuecomment-399611854
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However if in `/nix/store` i do
```
echo **/swrast_dri.so           
3nv0699k6d9rgx6qd4dabq6sxjg7qkca-mesa-noglu-17.3.6-drivers/lib/dri/swrast_dri.so
```
but
```
echo **/i1965_dri.so 
zsh: no matches found: **/i1965_dri.so
```
