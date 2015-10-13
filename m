From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't enable copy-com service
Date: Tue, 13 Oct 2015 18:17:18 +0000
Message-ID: <10379.c147800842@nixpkgs.nixlore.dev>
In-Reply-To: <10379@nixpkgs.nixlore.dev>
References: <10379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10379#issuecomment-147800842
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, sorry.

```
Oct 14 00:03:59 nixos CopyConsole[599]: Starting copy...0x00000000b58b9940 YAgentSyncInstance:Setting root path to '/home/wedens/Copy'
Oct 14 00:03:59 nixos CopyConsole[599]: 0x00000000b58b9940 YAgentSyncInstance:Root path is set to '/home/wedens/Copy'
Oct 14 00:03:59 nixos CopyConsole[599]: 0x00000000b58b9940 YAgentSyncInstance:Failed to do login by auth token tasks Exception - Description: Curl failed to post data (Couldn't resolve host name) Original: 155 Mapped: 155 Location: RaisePostError:/home/jenkins/workspace/Copy_Agent_Linux-1.4/libcloud/CloudSync/Core/YHttpClient.cpp:436
Oct 14 00:03:59 nixos CopyConsole[599]: 0x00000000b58b9940 CopyConsole::YCopyConsole:Exception - Description: Curl failed to post data (Couldn't resolve host name) Original: 155 Mapped: 155 Location: RaisePostError:/home/jenkins/workspace/Copy_Agent_Linux-1.4/libcloud/CloudSync/Core/YHttpClient.cpp:436
Oct 14 00:03:59 nixos CopyConsole[599]: Error: Curl failed to post data
Oct 14 00:03:59 nixos systemd[1]: copy-com-wedens.service: main process exited, code=exited, status=155/n/a
Oct 14 00:03:59 nixos systemd[1]: Unit copy-com-wedens.service entered failed state.
Oct 14 00:03:59 nixos systemd[1]: copy-com-wedens.service failed.
```
