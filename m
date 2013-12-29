From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager-applet: re-do schema generation
Date: Sun, 29 Dec 2013 14:14:13 +0000
Message-ID: <1391.c31317664@nixpkgs.nixlore.dev>
In-Reply-To: <1391@nixpkgs.nixlore.dev>
References: <1391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1391#issuecomment-31317664
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if evince uses the schema file from nm-applet or the other way around? If this is not an issue, I think this pull, with the addition of meta.priority = some-non-default-value, sounds like a good fix. Right?
