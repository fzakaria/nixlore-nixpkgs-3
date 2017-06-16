From: "brittAnderson" <brittAnderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use fontconfig in a derivation?
Date: Fri, 16 Jun 2017 00:39:40 +0000
Message-ID: <26586.c308901869@nixpkgs.nixlore.dev>
In-Reply-To: <26586@nixpkgs.nixlore.dev>
References: <26586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26586#issuecomment-308901869
X-GitHub-Login: brittAnderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the pointer, but I am afraid it is not enough for me. Although I am trying to set up an environment for Psychopy, the code that I am trying to run needs Pyglet and it is pyglet that is not able to find the fontconfig. It also strikes me as puzzling that python libraries that need access to the location of fonts, such as matplotlib and pyglet, don't get those environment variables built for them. 

In my case, the demos for psychopy that I am trying to run might need both matplotlib and pyglet. Is each of those going to require its own unique FONT_CONFIG line?

So, I appreciate your help, and I do think the inability to import pyglet and have it find the fonts it needs without setting special path variables is an issue, but I will close it as I am not going to pursue this further at this time. The lure or reproducibility is offset by the time required to figure out how to achieve it.

I did see your partial draft of a python tutorial, but it doesn't mention anything about run commands and the like which feature in your matplotlib comment. You might consider enclosing instructions for how to do something like this in your tutorial when you get back to it. I look forward to reading future versions.Thanks.
