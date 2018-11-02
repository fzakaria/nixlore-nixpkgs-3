From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: generate updateMicrocode
Date: Fri, 02 Nov 2018 15:59:38 +0000
Message-ID: <33018.c435427740@nixpkgs.nixlore.dev>
In-Reply-To: <33018@nixpkgs.nixlore.dev>
References: <33018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33018#issuecomment-435427740
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It replaces non-free code with a more up2date non-free code. Given Meltdown and Spectre this should be the default.

Especially since it would be generated at installation time. Accompanied with the right comment, users who *really* want to have outdated CPUs will be notified and can delete one line. (well two with the comment).
