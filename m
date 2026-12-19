From: "DiogoAlbq" <DiogoAlbq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ra: init at 0.1.0
Date: Sat, 19 Dec 2026 14:11:46 +0000
Message-ID: <604281.c7868558309@nixpkgs.nixlore.dev>
In-Reply-To: <604281@nixpkgs.nixlore.dev>
References: <604281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604281#issuecomment-7868558309
X-GitHub-Login: DiogoAlbq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fk29g 
I see your point, and after thinking about it a bit more, I think you're right about the timing.

RA works on most Linux distributions, but NixOS is still something I need to work on. I don't want to submit something that isn't properly supported on the platform it's being packaged for.

About its usefulness, the idea behind RA is pretty simple. Most of what it does can already be done manually, but you need to know which settings to use and how to configure them for each game.

RA takes care of much of that automatically. The goal is to make gaming on Linux easier, especially for NVIDIA users, without requiring them to spend time figuring out all the different configurations themselves. It's more about making existing tools and settings easier to use than introducing something entirely new.

I also understand your point about the number of potential users. The project is still new, and I don't have enough evidence yet to say how many people will actually use it.

So I think it makes sense to hold off on the Nixpkgs submission for now. I'd rather focus on development, get NixOS support working properly and give the project more time to grow.

I'd still like to have RA included in Nixpkgs eventually. Would it be possible to submit another PR in the future, once the project is more mature and has a larger user base?

Also, English isn't my native language, so I apologize in advance if there are any grammatical mistakes or if something I've written isn't entirely clear. I'm still learning and trying to improve my English every day.
