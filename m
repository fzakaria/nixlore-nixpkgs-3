From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rename iso_graphical to iso_plasma5
Date: Sun, 18 Aug 2019 04:21:41 +0000
Message-ID: <66640.c522289996@nixpkgs.nixlore.dev>
In-Reply-To: <66640@nixpkgs.nixlore.dev>
References: <66640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66640#issuecomment-522289996
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @aanderse :sparkles: I really do appreciate your perspective.

---

@edolstra 

##### The following is just the general thoughts floating around in my head

I also want to note that someone is or should be responsible that GNOME in nixpkgs is suitable for production on users machines, and honestly has been part of the Release Engineering process.

I'd say from my experience improving this and user feedback it's extremely suitable for an ISO in distribution, I'm already responsible for GNOME's user experience. If we need policies for what desktop environments should be marked as officially supported in nixpkgs we should have that. I'd suggest a form of a group, comprised of
* People responsible for QA
* Release Engineering
* Infrastructure
* Desktop environment maintainers

And people who can be responsible for the final say like you.
This would create a great bridge of communication.

I'd also like to address the concern of people not knowing which ISO to choose.
Someone would already know this by which desktop environment they were going to use, and telling if something is better is difficult. NixOS does not have a default desktop environment, it's flexible for anyone's preferences and they can simply declare what it is they want with an option.

This is nice but adds a pretty serious level of ambiguity to users, this is why Fedora for example has "Spins" and Ubuntu's default is now GNOME but there's still things like Kubuntu or Ubuntu Mate.
Without any level of definition, to start with an ISO, I can't communicate a user experience that could be pleasant to incoming users because they simply cannot see it.
