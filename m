From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] mosquitto: 1.5.8 -> 1.5.9, addressing CVE-2019-11779
Date: Mon, 25 Nov 2019 22:59:53 +0000
Message-ID: <74210.c558379149@nixpkgs.nixlore.dev>
In-Reply-To: <74210@nixpkgs.nixlore.dev>
References: <74210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74210#issuecomment-558379149
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooooooh that's a cute one!! :smile_cat: 

> a SUBSCRIBE packet containing a topic that consists of approximately 65400 or more '/' characters, i.e. the topic hierarchy separator, then a stack overflow will occur
