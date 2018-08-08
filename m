From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5 Present windows feature is broken
Date: Wed, 08 Aug 2018 09:40:49 +0000
Message-ID: <44542.c411348497@nixpkgs.nixlore.dev>
In-Reply-To: <44542@nixpkgs.nixlore.dev>
References: <44542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44542#issuecomment-411348497
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was working fine 3 weeks ago. No, nothing is happening (which is already in the first message I had written in this issue). 

No, because I am not willing to do a potential data migration from 5.13 back to 5.12. If the standard solution is to "upgrade", then it means defacto that there is no stable branch anymore. 

The purpose of a stable branch is that people can use the operating system. Developers of NixOS or enthusiasts can run unstable. 

It should not be a normal part of the work flow to ask people to upgrade to unstable versions for packages with potentially complex data migration issues. 

When it concerns a package for which such migration issues do not exist, this is not an issue.

I'd expect there to be an API where you can trigger the event the hotcorner thing creates such that it becomes possible to get an actual error. Alternatively, running plasmashell in some debug mode with a *lot* of output. 

I think a maintainer should run plasma in debug mode all the time and systematically eliminate warnings such that when there is an issue, there is only *one* warning.
