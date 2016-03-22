From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd Capabilities issue
Date: Tue, 22 Mar 2016 23:03:03 +0000
Message-ID: <11184.c200071106@nixpkgs.nixlore.dev>
In-Reply-To: <11184@nixpkgs.nixlore.dev>
References: <11184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11184#issuecomment-200071106
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the service API should make this more convenient and discoverable for people who have not and do not want to spend too much time reading `systemd.exec(5)` and friends. I think that'd encourage service writers to minimize privileges &c to a greater extent than what we currently see in NixOS.

Perhaps we should open a separate issue for this? A good first step would be writing a brief section on "useful" systemd directives, which could be a part of the chapter that describes how to write a new service.
