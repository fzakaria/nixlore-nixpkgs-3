From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: enable official branding
Date: Mon, 16 Apr 2018 09:07:25 +0000
Message-ID: <36449.c381531381@nixpkgs.nixlore.dev>
In-Reply-To: <36449@nixpkgs.nixlore.dev>
References: <36449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36449#issuecomment-381531381
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thunderbird might need to play sound on certain actions (sending mail, archiving, receiving new mail). There are addons that add more sounds, like [ToneQuilla](https://addons.mozilla.org/en-US/thunderbird/addon/tonequilla/).

PulseAudio is the configuration supported by upstream.
