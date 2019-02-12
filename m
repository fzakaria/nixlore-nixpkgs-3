From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set `allowUnfree = true` by default and change name
Date: Tue, 12 Feb 2019 23:24:24 +0000
Message-ID: <55616.c462982787@nixpkgs.nixlore.dev>
In-Reply-To: <55616@nixpkgs.nixlore.dev>
References: <55616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55616#issuecomment-462982787
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I strongly disagree with setting allowUnfree = true by default, because that makes NixOS unsafe to use in commercial installations if users don't pay attention to this option. It would be easy to violate an unfree license by installing unfree software in this scenario.

This is partly true, but you forget that every person deploying this for business purposes will already be familiar with NixOS, and will go looking for this setting to avoid patent violations. You're putting the burden of research on new users, to whom this feature is an annoyance. Like I've said before, the feature is there for those who need it, but should not be forced on those who don't. I repeat: it is a *feature* for a few but an annoyance for *everybody* else. If you truly want NixOS to thrive, you need to make it hospitable for new users, not developers who are already familiar with NixOS. If this were a docker deployment, then, sure, you could have it on by default when the docker build is made (granted, I don't know much about docker). If this is a host operating system in a server environment, then the administrator should have used this OS on a personal basis and become familiar with its main concepts and can look for useful features. But in order for NixOS to attract new talent, you've stepped squarely out of the realm of deployment and squarely into the realm of marketing. NixOS must be marketed as a personal asset, not just some digital industrial machinery. That is a huge mistake that Unix/Linux developers rarely get through their heads. Do you want to know why Ubuntu is so popular and has so much funding and is the de-facto recommendation for new users? Because they finally made it an asset to a new user. NixOS is not a niche product. It is a fundamental rewrite of the existing way that things are done. It is a competitor, not a complementary piece of software, so it must steal competition in order to stay alive. In order to steal competition, you have to do two things:

1. provide an advantage (the package manager) and 
2. make it accessible to new-comers

Unix/Linux people have always had trouble grasping the concept of accessibility as the life-blood of software. (This is why the legendary LaTeX project is effectively dead, and why Firefox is not). Go read any research article on market competition and it shows that for the vast majority of users, point number 2 above, which is termed marketing and ease-of-use in the context of most products, is the critical decider in a product's longevity. It is the decider because it is consistent with human psychology: Intuition is the easy answer, while thinking is the hard answer. Read Daniel Kahneman's book, *Thinking, Fast and Slow* or just look at any behavioral economics resource online, including Wikipedia; you will find Kahneman and Tversky cited all over the place. There are only a small subset of people that actively fight against the intuitive easy answer to find an advantage. You can even tell how productive someone is at work, if you know whether they kept their OS's default browser or installed a 3rd party browser (source: https://www.ted.com/talks/adam_grant_the_surprising_habits_of_original_thinkers/transcript?language=en skip to 9:50). This effect is the same one driving product adoption. You have to fight to make yourself easy to use, in order to gain adoption.

Psychology of early adopters:
https://www.psychologytoday.com/us/blog/communication-central/201012/spreading-ideas-what-role-do-you-play
