From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable vsyscalls by default
Date: Fri, 28 Apr 2017 15:41:18 +0000
Message-ID: <25289.c298032656@nixpkgs.nixlore.dev>
In-Reply-To: <25289@nixpkgs.nixlore.dev>
References: <25289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25289#issuecomment-298032656
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I wouldn't imagine this specifically affects statically linked programs, just programs linked against very old glibcs...
