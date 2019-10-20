From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: CVE-2019-13232
Date: Sun, 20 Oct 2019 02:59:16 +0000
Message-ID: <71401.c544215736@nixpkgs.nixlore.dev>
In-Reply-To: <71401@nixpkgs.nixlore.dev>
References: <71401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71401#issuecomment-544215736
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not claim to have built all dependent packages.
I just verified that the reported false positives (Lua packages and firefox's omni.ja) disappear when adding  6d351831be705cc26d897db44f878a978f4138fc as patch.
How would you like to review my pull request? :D
