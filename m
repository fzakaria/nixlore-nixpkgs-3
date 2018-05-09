From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting to extend sudo password validity
Date: Wed, 09 May 2018 20:47:57 +0000
Message-ID: <40157.c387870725@nixpkgs.nixlore.dev>
In-Reply-To: <40157@nixpkgs.nixlore.dev>
References: <40157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40157#issuecomment-387870725
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should create an extra nixos option for this. It is related to other options, like `timestamp_type`, `timestampdir`, `timestampowner`.  IMO it's better to provide a safe default only and let users configure these advanced settings manually in `extraConfig`.
