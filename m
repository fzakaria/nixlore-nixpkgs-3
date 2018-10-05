From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM gone in 18.09?
Date: Fri, 05 Oct 2018 20:24:05 +0000
Message-ID: <47760.c427488327@nixpkgs.nixlore.dev>
In-Reply-To: <47760@nixpkgs.nixlore.dev>
References: <47760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47760#issuecomment-427488327
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Do you know what is needed for an element such as "Suspend to RAM" to show up in that list? I also noticed that the battery applet is not loaded/visible, which might be related, since it's all related to power management.

For a good desktop experience in releases, there should be a test that makes sure that all the basics are there. Not sure how you fake the existence of a battery in a VM, but that is possible, IIRC. Longterm it's probably best to cooperate with the Plasma5 developers to make them write such tests. Is there any contact with the Plasma5 community from the NixOS side?
