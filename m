From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opendoas: init at 0.3.2 (WIP)
Date: Sat, 02 Jul 2016 22:53:24 +0000
Message-ID: <16667.c230125900@nixpkgs.nixlore.dev>
In-Reply-To: <16667@nixpkgs.nixlore.dev>
References: <16667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16667#issuecomment-230125900
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting things into /var/setuid-wrappers requires a NixOS option: `security.setuidPrograms` (or the more advanced `security.setuidOwners`).
