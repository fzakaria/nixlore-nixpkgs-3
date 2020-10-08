From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_u2f: also require first factor?
Date: Thu, 08 Oct 2020 18:33:29 +0000
Message-ID: <29172.c705748959@nixpkgs.nixlore.dev>
In-Reply-To: <29172@nixpkgs.nixlore.dev>
References: <29172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29172#issuecomment-705748959
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is configurable now, with:

```nix
{
  security.pam.u2f.control = "required";
}
```
