From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "No space left on device" running out of Inodes on server
Date: Tue, 11 Feb 2020 17:01:36 +0000
Message-ID: <79109.c584738866@nixpkgs.nixlore.dev>
In-Reply-To: <79109@nixpkgs.nixlore.dev>
References: <79109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79109#issuecomment-584738866
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you elaborate why not? Because out my perspective if someone enables automatic garbage collection the reason is because he/she wants to clear the floating packages automatically. If auto gc does not do that then I do find that misleading (and if I do others will probably too). I mean you could also set it to 90d default. 3 months of old packages should be more then enough, right? 
Especially if that leads to such a catastrophic failure / data loss which is seriously hard to find, if you do not know where to look.
