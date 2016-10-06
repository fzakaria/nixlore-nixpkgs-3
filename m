From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pythonFull vs. python distinction causes (me) a lot of pain
Date: Thu, 06 Oct 2016 14:55:48 +0000
Message-ID: <19255.c251987910@nixpkgs.nixlore.dev>
In-Reply-To: <19255@nixpkgs.nixlore.dev>
References: <19255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19255#issuecomment-251987910
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just made an attempt with adding an extra output and copying the tkinter files into it. However, the closure size of the main output was hardly affected by it. If I however build without tk/X11 support by removing the inputs, the size is much smaller. This leads me to think there are other references to the libraries, outside of the files I copied. Do you have any suggestions in how to find those references?
