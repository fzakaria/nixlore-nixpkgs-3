From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager doesn't save config
Date: Thu, 12 Mar 2020 06:47:49 +0000
Message-ID: <67736.c598032968@nixpkgs.nixlore.dev>
In-Reply-To: <67736@nixpkgs.nixlore.dev>
References: <67736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67736#issuecomment-598032968
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for clarification. I understand where you are coming from. But I disagree. The applications (`virt-manager`, `meld`, ....) have a dependency  on `dconf`. Not the window manager. 

If I do install a desktop environment I kind of expect it to come with an awful lot of clutter I will most likely never use. On the other hand, if I just install a windows manager or as suggested `xserver`, I would not expect this to only install whatever is needed to run the window manager or `xserver`.

But anyways my opinion on this is not as strong as I couldn't live with the solution suggested by you, @volth .
