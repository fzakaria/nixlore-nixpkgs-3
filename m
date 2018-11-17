From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.03)
Date: Sat, 17 Nov 2018 15:56:48 +0000
Message-ID: <50377.c439627168@nixpkgs.nixlore.dev>
In-Reply-To: <50377@nixpkgs.nixlore.dev>
References: <50377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50377#issuecomment-439627168
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vulnix isn't aware about this yet, or so it seems https://github.com/NixOS/nixpkgs/issues/50368 :) (and we're quite lucky in this case, as it detected vulnerabilities on darwin that wouldn't have been detected otherwise because vulnix, I guess, runs on linux)
