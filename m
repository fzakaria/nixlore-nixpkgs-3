From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopro: init at 1.0
Date: Tue, 30 Jul 2019 23:32:57 +0000
Message-ID: <65607.c516634811@nixpkgs.nixlore.dev>
In-Reply-To: <65607@nixpkgs.nixlore.dev>
References: <65607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65607#issuecomment-516634811
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg what I meant by that is changing the dependencies such as mplayer to just exposing the `mencoder` tool, for the purpose of this tool, it doesn't really need everything else that gets bundled in the 500MB mplayer closure.
