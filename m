From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undervolt: init at 0.2.8
Date: Thu, 20 Feb 2020 11:20:50 +0000
Message-ID: <44919.c588971051@nixpkgs.nixlore.dev>
In-Reply-To: <44919@nixpkgs.nixlore.dev>
References: <44919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44919#issuecomment-588971051
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Atemu, I don't think there is any reason it needs to be 2 minutes. I copied the duration from the README of undervolt: https://github.com/georgewhewell/undervolt 

Re-reading the README it looks like they actually use a 30 second interval. I'm not sure why it needs to be so short but at the time I wrote this PR I didn't dig into the reason why. I wouldn't be surprised if just setting the value on boot works fine but you'd need to test it to be sure \:)
