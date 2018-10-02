From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add 4 companion apps for applications/audio/fldigi
Date: Tue, 02 Oct 2018 19:46:19 +0000
Message-ID: <47677.r160889510@nixpkgs.nixlore.dev>
In-Reply-To: <47677@nixpkgs.nixlore.dev>
References: <47677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47677#pullrequestreview-160889510
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also add `autoreconfHook` to `nativeBuildInputs`. It is not really required but regenerating autotools scripts can save us some trouble it put correct paths into the configure files.
