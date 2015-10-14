From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc and taskwarrior use deprecated 'have' command from bash-completion package
Date: Wed, 14 Oct 2015 18:55:02 +0000
Message-ID: <9616.c148155779@nixpkgs.nixlore.dev>
In-Reply-To: <9616@nixpkgs.nixlore.dev>
References: <9616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9616#issuecomment-148155779
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The `$GREP_OPTIONS` bug did indeed exist for a long time, but it seems to be fixed now (so you can remove the unset in your profile :) ).
