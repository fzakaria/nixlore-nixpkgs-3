From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS Event Daemon Service Not Working - error (Reason: Invalid argument)
Date: Mon, 08 May 2017 08:25:17 +0000
Message-ID: <25566.c299804479@nixpkgs.nixlore.dev>
In-Reply-To: <25566@nixpkgs.nixlore.dev>
References: <25566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25566#issuecomment-299804479
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ZED_EMAIL_PROG="sendmail"` is probably not in path of the zed service. `/run/wrappers/bin/sendmail` might be a better choice.
