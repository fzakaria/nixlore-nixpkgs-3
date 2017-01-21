From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ZfsUnstable: 0.7.0-rc2 -> 0.7.0-rc3
Date: Sat, 21 Jan 2017 22:41:42 +0000
Message-ID: <22020.c274293070@nixpkgs.nixlore.dev>
In-Reply-To: <22020@nixpkgs.nixlore.dev>
References: <22020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22020#issuecomment-274293070
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I'm not sure if we should to be honest. Maybe downgrade the error to a warning?

One thing which is a little bit annoying from feedback from "my" users is that they don't know how to enable the unstable version, so I pushed a commit that adds a hint to the error message.
