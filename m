From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Fri, 25 Jul 2014 12:35:58 +0000
Message-ID: <2450.c50142961@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-50142961
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 
Is it means including uim as a direct/indirect depedency of the GTK+ applications? There are several input methods other than uim such as fcitx, SCIM, and IBus. Including all of them is possible but wasteful a bit, isn't it?
