From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkp224o: 1.3.0 -> 1.4.0
Date: Sat, 15 Feb 2020 14:34:36 +0000
Message-ID: <74458.c586596076@nixpkgs.nixlore.dev>
In-Reply-To: <74458@nixpkgs.nixlore.dev>
References: <74458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74458#issuecomment-586596076
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with:

```
[nix-shell:~/.cache/nixpkgs-review/pr-74458]$ ./results/mkp224o/bin/mkp224o-amd64-64-20k foo                                                                                                                                                   
sorting filters... done.                                                                                                                                                                                                                       
filters:                                                                                                                                                                                                                                       
        foo                                                                                                                                                                                                                                    
in total, 1 filter                                                                                                                                                                                                                             
using 8 threads                                                                                                                                                                                                                                
foonoxwonjg7dhpmua42x5frvzq4pzwaieaebpku2y35or4zwdtycvid.onion                                                                                                                                                                                 
fooru37o45xvsxccjwglptyrti5bcgmcp5l246leds3gykh3qptnanad.onion                                                                                                                                                                                 
footoaecnyc3uv4empfq6pu7bpy6kusmmkdlu7kfimk7oefcvvjzjead.onion                                                                                                                                                                                 
fooexukaj7axkowkpcdseq7oggrm7ebuarxtc2h4jyhxdpwe5vfl7vad.onion                                                                                                                                                                                 
[... many more lines ...]
```
