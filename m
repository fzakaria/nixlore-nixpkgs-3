From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS install in VMWare VM print_req_error: I/O error
Date: Thu, 22 Aug 2019 14:08:29 +0000
Message-ID: <67248.c523922489@nixpkgs.nixlore.dev>
In-Reply-To: <67248@nixpkgs.nixlore.dev>
References: <67248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67248#issuecomment-523922489
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is your NixOS installation attempting to read from the CDROM/DVDROM (sr0) during boot?
