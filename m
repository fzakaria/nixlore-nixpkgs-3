From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [17.03] Cannot use logcheck service
Date: Tue, 21 May 2024 00:46:39 +0000
Message-ID: <29906.c2121494425@nixpkgs.nixlore.dev>
In-Reply-To: <29906@nixpkgs.nixlore.dev>
References: <29906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29906#issuecomment-2121494425
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be back as of 23.11. I'm getting:
```
rm: cannot remove '/nix/store/0jf40ka5j0bmbqaf7vfzfi6iqj8cd8xv-logcheck-default-rules/logcheck.logfiles.d/syslog.logfiles': Permission denied
rm: cannot remove '/nix/store/0jf40ka5j0bmbqaf7vfzfi6iqj8cd8xv-logcheck-default-rules/logcheck.logfiles.d/journal.logfiles': Permission denied
```
