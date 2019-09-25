From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl-gui: init at 0.4
Date: Wed, 25 Sep 2019 00:05:34 +0000
Message-ID: <69343.c534794398@nixpkgs.nixlore.dev>
In-Reply-To: <69343@nixpkgs.nixlore.dev>
References: <69343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69343#issuecomment-534794398
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run the program, add URLs to download, but when i hit start,

it "download latest youtube-dl" (should use packaged) and tries to download the videos. That fails.

![Screenshot from 2019-09-25 02-00-35](https://user-images.githubusercontent.com/91113/65558901-c0f5af00-df38-11e9-8386-88b4a0f383ef.png)

![Screenshot from 2019-09-25 02-05-05](https://user-images.githubusercontent.com/91113/65558938-e84c7c00-df38-11e9-8b11-ce3142a16779.png)

When i hit reload, the download begins sucessfully!

![Screenshot from 2019-09-25 02-08-50](https://user-images.githubusercontent.com/91113/65559106-98ba8000-df39-11e9-8834-211097408de9.png)
