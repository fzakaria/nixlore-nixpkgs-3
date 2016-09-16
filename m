From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pump.io service: remove
Date: Fri, 16 Sep 2016 11:46:06 +0000
Message-ID: <18615.c247580952@nixpkgs.nixlore.dev>
In-Reply-To: <18615@nixpkgs.nixlore.dev>
References: <18615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18615#issuecomment-247580952
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think these are good arguments for instead pushing the new version, which I will do on the weekend. Something needs to be done -- either upgrade or remove -- because the new version has XSS-related fixes.

For the record, the previous tooling also produces very verbose packages. It's because of a combination of things -- many small npm packages, loose version bounds in npm packages, and (recursively) each dependency of each package having its own private set of dependencies.
