From: "JonnyHaystack" <JonnyHaystack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble rendering fonts in IntelliJ when using OpenJDK from nixpkgs
Date: Fri, 12 Aug 2022 09:26:55 +0000
Message-ID: <29151.c1212912200@nixpkgs.nixlore.dev>
In-Reply-To: <29151@nixpkgs.nixlore.dev>
References: <29151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29151#issuecomment-1212912200
X-GitHub-Login: JonnyHaystack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting what seems to be this exact same issue on 22.05 channel, and I am using the jetbrains.jdk package for IDEA 😕 appears to mostly happen with italic font or bold+italic font, but sometimes other things too. Like in this breakpoint condition text box when you expand it the rendering becomes bugged even though it's fine when not expanded.

Not expanded:
![image](https://user-images.githubusercontent.com/1266473/184325791-30dc5f8a-2287-4551-8deb-a1c9193fee0d.png)
Expanded:
![image](https://user-images.githubusercontent.com/1266473/184325869-72416c9c-1ea0-4039-9401-6fb66726ec0e.png)
