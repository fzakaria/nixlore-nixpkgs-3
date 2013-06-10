From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rmlint, a tool for removing duplicate files
Date: Mon, 10 Jun 2013 02:47:54 +0000
Message-ID: <605.c19178952@nixpkgs.nixlore.dev>
In-Reply-To: <605@nixpkgs.nixlore.dev>
References: <605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605#issuecomment-19178952
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure makeFlags are needed. Usually prefix is automagically passed to the build script, and this rarely breaks. This isn't a big deal of course. Just a hint to save some space and time :)
