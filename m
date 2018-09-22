From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslogd: fix broken module
Date: Sat, 22 Sep 2018 13:48:19 +0000
Message-ID: <47134.c423745480@nixpkgs.nixlore.dev>
In-Reply-To: <47134@nixpkgs.nixlore.dev>
References: <47134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47134#issuecomment-423745480
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR appears to make it impossible to run rsyslogd without forwarding everything from journald to rsyslogd. It this really the desired behaviour?

I also thought ForwardToSyslog had been off by default several years, iirc. Am I mistaken?
