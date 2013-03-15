From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wicd failure
Date: Fri, 15 Mar 2013 17:59:43 +0000
Message-ID: <379.c14975752@nixpkgs.nixlore.dev>
In-Reply-To: <379@nixpkgs.nixlore.dev>
References: <379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379#issuecomment-14975752
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I understood that alright, but I think I did test with a clear PYTHONPATH (I'm on a different machine now and can't be 100% sure). I noticed afterwards that you mentioned you also tried without the python-dbus changes and got the same error, although you didn't have the daemon running. The traceback looks like it tries to send a notification ... just a guess, but perhaps I didn't run into this error because I did have the daemon running? At any rate, I will try to see if gio is available for import and also try without the daemon running and see what happens.
