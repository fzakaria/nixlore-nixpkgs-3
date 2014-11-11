From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsecurity: enable GRKERNSEC_NO_SIMULT_CONNECT by default
Date: Tue, 11 Nov 2014 12:44:57 +0000
Message-ID: <4937.c62541692@nixpkgs.nixlore.dev>
In-Reply-To: <4937@nixpkgs.nixlore.dev>
References: <4937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4937#issuecomment-62541692
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can actually be used: "webrtc is built on ICE (interactivity connectivity establishment).  ICE
support for TCP (RFC6544) uses TCP simultaneous connect.  webrtc
supports tcp connections.". 

Relevant discussion on why sysctl tcp_simult_connect hasn't landed: http://article.gmane.org/gmane.linux.documentation/9425
