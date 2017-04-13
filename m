From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo VM is old
Date: Thu, 13 Apr 2017 10:51:43 +0000
Message-ID: <24616.c293857137@nixpkgs.nixlore.dev>
In-Reply-To: <24616@nixpkgs.nixlore.dev>
References: <24616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24616#issuecomment-293857137
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I nagged a little bit more (sigh, I don't like being that guy) and it sounds like they are going to make a new VM release but don't have the time at the moment due to an upcoming image release and conference ([mailing list post](http://lists.pharo.org/pipermail/pharo-users_lists.pharo.org/2017-April/031429.html)).

I am tempted to wait for a while and see what happens upstream. Browsing the [archive](http://files.pharo.org/vm/src/vm-unix-sources/blessed/) it looks like they usually make a VM release every few months and it's an exceptional situation now.

In the background I need to do a little more digging to understand the VM development work that is ongoing, specifically the status of transitioning to the new [Spur](http://www.mirandabanda.org/cogblog/about-cog/) VM and from 32-bit to 64-bit mode. I have the impression there is a lot going on in that space at the moment. It would be nice to shield nixpkgs users from having to worry about this if possible.
