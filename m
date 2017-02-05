From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix service: don't empty local_recipient_maps
Date: Sun, 05 Feb 2017 22:42:48 +0000
Message-ID: <22431.c277556229@nixpkgs.nixlore.dev>
In-Reply-To: <22431@nixpkgs.nixlore.dev>
References: <22431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22431#issuecomment-277556229
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this shouldn't be backported as this is a breaking change. Added an entry to the changelog.
