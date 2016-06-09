From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-power-man crash on resume from suspend
Date: Thu, 09 Jun 2016 13:08:31 +0000
Message-ID: <8595.c224888891@nixpkgs.nixlore.dev>
In-Reply-To: <8595@nixpkgs.nixlore.dev>
References: <8595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8595#issuecomment-224888891
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose looking at `coredumpctl` might help (maybe `systemd.coredump.enable = true` needs to be on first).
