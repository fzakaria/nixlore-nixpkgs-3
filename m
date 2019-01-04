From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Fri, 04 Jan 2019 00:55:08 +0000
Message-ID: <9735.c451325805@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-451325805
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rowhit I guess I had a similar issue. Can you double check 
a) That your metadata.yaml refers the correct folder e.g. `template` vs. `templates`
b) The metadata tar contains all files. `metadata.yaml` and `templates/hostname.tpl`
