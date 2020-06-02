From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Tue, 02 Jun 2020 20:13:56 +0000
Message-ID: <87914.c637781020@nixpkgs.nixlore.dev>
In-Reply-To: <87914@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#issuecomment-637781020
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anything else need to be done before this can be merged? 
(Probably combining all but the first commit into one, with title "jamulus: init at 3.5.5")

I'd suggest to postpone the considerations about additional installation of .desktop files and icons, until a clean solution existis in jamulus. They aren't necessary for core funcionality anyway and would increase the complexity here by quite a bit.
