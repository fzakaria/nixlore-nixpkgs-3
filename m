From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add recursive directory substitution support to substituteAll
Date: Tue, 07 Oct 2014 18:15:38 +0000
Message-ID: <4145.c58232586@nixpkgs.nixlore.dev>
In-Reply-To: <4145@nixpkgs.nixlore.dev>
References: <4145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4145#issuecomment-58232586
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a new version which accepts "src" directory and "files" list; this way we also avoid mass rebuild. Handles spaces the right way, too.
