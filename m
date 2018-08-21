From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Tue, 21 Aug 2018 08:01:24 +0000
Message-ID: <43754.c414586583@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-414586583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=108a898b-176e-476f-acc5-6e04f32d5fd9)

Attempted: digikam

Partial log (click to expand)
```
/build/source/build/libs/album/digikamalbum_src_autogen/EWIEGA46WW/../../../../../libs/album/albummanager.h:894:1:   required from here
/build/source/build/libs/album/digikamalbum_src_autogen/EWIEGA46WW/../../../../../libs/album/albummanager.h:788:18: warning: zero as null pointer constant [-Wzero-as-null-pointer-constant]
/build/source/build/libs/album/digikamalbum_src_autogen/EWIEGA46WW/../../../../../libs/album/albummanager.h: In instantiation of 'Digikam::AlbumPointer<T>::AlbumPointer() [with T = Digikam::DAlbum]':
/nix/store/qcfmvqbcl7m0qrmz4si9qnms8ayh4smn-qtbase-5.11.1-dev/include/QtCore/qmetatype.h:777:16:   required from 'static void* QtMetaTypePrivate::QMetaTypeFunctionHelper<T, Accepted>::Construct(void*, const void*) [with T = Digikam::AlbumPointer<Digikam::DAlbum>; bool Accepted = true]'
/nix/store/qcfmvqbcl7m0qrmz4si9qnms8ayh4smn-qtbase-5.11.1-dev/include/QtCore/qmetatype.h:1719:53:   required from 'int qRegisterNormalizedMetaType(const QByteArray&, T*, typename QtPrivate::MetaTypeDefinedHelper<T, (QMetaTypeId2<T>::Defined && (! QMetaTypeId2<T>::IsBuiltIn))>::DefinedType) [with T = Digikam::AlbumPointer<Digikam::DAlbum>; typename QtPrivate::MetaTypeDefinedHelper<T, (QMetaTypeId2<T>::Defined && (! QMetaTypeId2<T>::IsBuiltIn))>::DefinedType = QtPrivate::MetaTypeDefinedHelper<Digikam::AlbumPointer<Digikam::DAlbum>, true>::DefinedType]'
/nix/store/qcfmvqbcl7m0qrmz4si9qnms8ayh4smn-qtbase-5.11.1-dev/include/QtCore/qmetatype.h:1749:42:   required from 'int qRegisterMetaType(const char*, T*, typename QtPrivate::MetaTypeDefinedHelper<T, (QMetaTypeId2<T>::Defined && (! QMetaTypeId2<T>::IsBuiltIn))>::DefinedType) [with T = Digikam::AlbumPointer<Digikam::DAlbum>; typename QtPrivate::MetaTypeDefinedHelper<T, (QMetaTypeId2<T>::Defined && (! QMetaTypeId2<T>::IsBuiltIn))>::DefinedType = QtPrivate::MetaTypeDefinedHelper<Digikam::AlbumPointer<Digikam::DAlbum>, true>::DefinedType]'
/build/source/build/libs/album/digikamalbum_src_autogen/EWIEGA46WW/../../../../../libs/album/albummanager.h:895:1:   required from here
/build/source/build/libs/album/digikamalbum_src_autogen/EWIEGA46WW/../../../../../libs/album/albummanager.h:788:18: warning: zero as null pointer constant [-Wzero-as-null-pointer-constant]
building of '/nix/store/ahfcx0yl7pag2a4dxh5lg65v5ndsagrc-digikam-5.9.0.drv' timed out after 1800 seconds
error: build of '/nix/store/ahfcx0yl7pag2a4dxh5lg65v5ndsagrc-digikam-5.9.0.drv' failed
```
