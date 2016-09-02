From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document design behind `/run/opengl-driver`
Date: Fri, 02 Sep 2016 17:00:52 +0000
Message-ID: <6802.c244431322@nixpkgs.nixlore.dev>
In-Reply-To: <6802@nixpkgs.nixlore.dev>
References: <6802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6802#issuecomment-244431322
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so let me ask a couple of specific follow-up questions which are still unclear to me:

> Many users want to use other drivers than those from mesa (including myself). For example, nouveau is typically much worse than the binary nvidia driver (in most respects).

Why does driver choice necessitate the additional symlink? I.e., why can my choice not just be another NixOS config option?

> I _think_ that using a different driver also implies the need to use the libGL*, libvdpau, etc. versions distributed with it.

Who could we ask to clarify this assumption?
