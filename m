From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Sun, 30 Jul 2023 18:19:55 +0000
Message-ID: <26722.c1657235512@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1657235512
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after adding `boot.kernelParams = [ "quiet" "udev.log_level=3" ];` there is no more messages in text mode

Is this actually what other distros do? I feel like it's an anti-pattern because it breaks plymouth's escape-to-see-logs feature.
