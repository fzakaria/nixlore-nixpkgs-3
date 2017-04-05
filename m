From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea.* should use bundled JRE and not system JRE
Date: Wed, 05 Apr 2017 17:03:37 +0000
Message-ID: <23115.c291928384@nixpkgs.nixlore.dev>
In-Reply-To: <23115@nixpkgs.nixlore.dev>
References: <23115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23115#issuecomment-291928384
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kendos-Kenlen I really wish we wouldn't do that, but on further consideration I don't think it matters here. We can add intellij-jdk as the dependency for old versions too, it doesn't matter that they weren't bundled with it.
