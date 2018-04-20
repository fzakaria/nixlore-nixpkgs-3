From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add stubby resolver daemon service module
Date: Fri, 20 Apr 2018 16:42:35 +0000
Message-ID: <38667.c383154471@nixpkgs.nixlore.dev>
In-Reply-To: <38667@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667#issuecomment-383154471
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I forgot to mention that I'm getting the following message in the systemd journal:

```Apr 20 15:26:09 wizylap systemd[1]: /nix/store/dh0mk6yh4nhnmh9j3yqimvwcch5h9sp4-unit-stubby.service/stubby.service:15: Unknown lvalue 'CapabilitiesBoundingSet' in section 'Service'```
