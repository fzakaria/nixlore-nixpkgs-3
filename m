From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: 5.2.13 -> 9.2.1
Date: Fri, 02 Nov 2018 18:03:11 +0000
Message-ID: <37365.c435462131@nixpkgs.nixlore.dev>
In-Reply-To: <37365@nixpkgs.nixlore.dev>
References: <37365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37365#issuecomment-435462131
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I withdraw my assertion this fixes CVE-2017-15367: the nixpkgs bacula package doesn't include bacula-web, and therefore is not vulnerable.

Backporting is thus likely a bad idea, given it'd be a big major version bump.
