From: "luke-clifton" <luke-clifton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Execline replace bash wrapper
Date: Tue, 15 Oct 2019 06:07:39 +0000
Message-ID: <71129.c542052821@nixpkgs.nixlore.dev>
In-Reply-To: <71129@nixpkgs.nixlore.dev>
References: <71129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71129#issuecomment-542052821
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I would prefer a wrapper program that just unconditionally added the path as above (though, I assume you missed a `setenv()` there).

It mimics what the bash wrapper did anyway. (actually, I'm always slightly annoyed that nixpkgs `makeWrapper` doesn't create little C programs like this instead of bash scripts)
