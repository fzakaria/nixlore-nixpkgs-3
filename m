From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Tue, 06 Nov 2018 01:09:28 +0000
Message-ID: <48637.c436094707@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-436094707
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling finished without problems. It took over 22 hours on an old 4 core (+HT) i7. First start also took some time.

The 27" display has a resolution of 2560 by 1440 pixels. The proportion of elements in greeter looks ok, but the Avatar and font is also broken.

![wire 2018-11-06 at 1 45 14](https://user-images.githubusercontent.com/91113/48036363-4aa55e00-e168-11e8-8028-d1ef233fed8b.jpeg)

![wire 2018-11-06 at 1 45 20](https://user-images.githubusercontent.com/91113/48036365-4ed17b80-e168-11e8-8da9-8922f7a4ef38.jpeg)

Another thing i noticed is that the plank doc don't have the elementary theme but the default theme. I had it installed before, but not started on the system (it's pretty fresh). So it should not had a config in /home before.

![wire 2018-11-06 at 1 42 12](https://user-images.githubusercontent.com/91113/48036405-82aca100-e168-11e8-8b0f-bb9987aa84cf.jpeg)

I have just tested it few seconds and will go on tomorrow. Already looks very good!
