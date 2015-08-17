From: "kmicu" <kmicu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxWrapper: switch to GStreamer 1.0
Date: Mon, 17 Aug 2015 18:09:42 +0000
Message-ID: <9293.c131912385@nixpkgs.nixlore.dev>
In-Reply-To: <9293@nixpkgs.nixlore.dev>
References: <9293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9293#issuecomment-131912385
X-GitHub-Login: kmicu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current version of Firefox plays video and **audio** on YouTube without problems for me. I am not using Adobe Flash though. In that case I assume that switch to GStreamer 1.0 is not related to your issue, but certainly this PR fixes GStreamer 1.0 interop.
