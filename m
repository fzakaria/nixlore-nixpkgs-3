From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at 20-08-2018
Date: Fri, 24 Aug 2018 07:48:43 +0000
Message-ID: <45430.c415680981@nixpkgs.nixlore.dev>
In-Reply-To: <45430@nixpkgs.nixlore.dev>
References: <45430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45430#issuecomment-415680981
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing. The author may have licensed their code under MIT. But since the derivation in nixpkgs includes the unfree sdk it should be marked unfree as they're packaged together. 

The best solution would be to make the vst sdk a separate unfree package and make `airwave` and `airwindows`  reference it as a dependency. That would correctly describe the licensing situation.
